import SceneKit
import UIKit

/// Soft HT lawn gazebo accents — octagon roof, benches, hanging baskets, string lights, path.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGazeboLook3D {

    static func applyAll(on root: SCNNode) {
        addGazeboFrame(on: root)
        addGazeboBenches(on: root)
        addHangingBaskets(on: root)
        addStringLights(on: root)
        addApproachPath(on: root)
        addCornerPlanters(on: root)
        addBirdFeeder(on: root)
        addWindSpinner(on: root)
        polishGazeboMaterials(on: root)
    }

    // MARK: - Frame

    /// Soft octagon gazebo frame + roof.
    private static func addGazeboFrame(on root: SCNNode) {
        if root.childNode(withName: "htGazeboFrame", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGazeboFrame"
        let p = WorldCoords3D.place(.lawn)
        let gazebo = GeometryKit3D.gazeboPavilion()
        gazebo.position = SCNVector3(p.x - 8.0, 0, p.z + 6.0)
        group.addChildNode(gazebo)
        root.addChildNode(group)
    }

    // MARK: - Benches

    /// Soft benches inside gazebo.
    private static func addGazeboBenches(on root: SCNNode) {
        if root.childNode(withName: "htGazeboBenches", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGazeboBenches"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let bench = GeometryKit3D.picnicBench()
            let a = Float(i) / 3 * .pi * 2
            bench.position = SCNVector3(p.x - 8.0 + cos(a) * 1.2, 0, p.z + 6.0 + sin(a) * 1.2)
            bench.eulerAngles.y = a + .pi / 2
            group.addChildNode(bench)
        }
        root.addChildNode(group)
    }

    // MARK: - Baskets

    /// Soft hanging flower baskets.
    private static func addHangingBaskets(on root: SCNNode) {
        if root.childNode(withName: "htGazeboBaskets", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGazeboBaskets"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let basket = GeometryKit3D.hangingBasket()
            let a = Float(i) / 4 * .pi * 2 + 0.4
            basket.position = SCNVector3(p.x - 8.0 + cos(a) * 1.8, 2.2, p.z + 6.0 + sin(a) * 1.8)
            group.addChildNode(basket)
        }
        root.addChildNode(group)
    }

    // MARK: - Lights

    /// Soft warm string-light cards.
    private static func addStringLights(on root: SCNNode) {
        if root.childNode(withName: "htGazeboLights", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGazeboLights"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let bulb = SCNNode(geometry: SCNSphere(radius: 0.05))
            let m = SCNMaterial()
            m.lightingModel = .constant
            m.diffuse.contents = TextureFactory3D.warmGlowDisc
            m.emission.contents = UIColor(red: 1.0, green: 0.85, blue: 0.5, alpha: 1)
            m.emission.intensity = 0.4
            bulb.geometry?.firstMaterial = m
            let a = Float(i) / 8 * .pi * 2
            bulb.position = SCNVector3(p.x - 8.0 + cos(a) * 1.5, 2.5, p.z + 6.0 + sin(a) * 1.5)
            bulb.castsShadow = false
            bulb.name = "htGazeboBulb-\(i)"
            group.addChildNode(bulb)
        }
        root.addChildNode(group)
    }

    // MARK: - Path

    /// Soft stepping path to gazebo.
    private static func addApproachPath(on root: SCNNode) {
        if root.childNode(withName: "htGazeboPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGazeboPath"
        let p = WorldCoords3D.place(.lawn)
        let mat = Materials3D.matte(
            UIColor(red: 0.55, green: 0.52, blue: 0.48, alpha: 1),
            roughness: 0.95,
            map: TextureFactory3D.stonePavers
        )
        for i in 0..<6 {
            let pad = SCNNode(geometry: SCNCylinder(radius: 0.3, height: 0.05))
            pad.geometry?.firstMaterial = mat
            pad.position = SCNVector3(p.x - 5.0 - Float(i) * 0.55, 0.025, p.z + 3.0 + Float(i) * 0.5)
            pad.castsShadow = false
            pad.name = "htGazeboPad-\(i)"
            group.addChildNode(pad)
        }
        root.addChildNode(group)
    }

    // MARK: - Planters

    /// Soft corner planters around gazebo.
    private static func addCornerPlanters(on root: SCNNode) {
        if root.childNode(withName: "htGazeboPlanters", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGazeboPlanters"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let pot = GeometryKit3D.porchPlanter()
            let a = Float(i) / 4 * .pi * 2
            pot.position = SCNVector3(p.x - 8.0 + cos(a) * 2.4, 0, p.z + 6.0 + sin(a) * 2.4)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    // MARK: - Bird feeder

    /// Soft bird feeder post.
    private static func addBirdFeeder(on root: SCNNode) {
        if root.childNode(withName: "htBirdFeeder", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBirdFeeder"
        let p = WorldCoords3D.place(.lawn)
        let feeder = GeometryKit3D.birdFeeder()
        feeder.position = SCNVector3(p.x - 10.5, 0, p.z + 7.5)
        group.addChildNode(feeder)
        root.addChildNode(group)
    }

    // MARK: - Wind spinner

    /// Soft decorative wind spinner.
    private static func addWindSpinner(on root: SCNNode) {
        if root.childNode(withName: "htWindSpinner", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWindSpinner"
        let p = WorldCoords3D.place(.lawn)
        let spinner = GeometryKit3D.windSpinner()
        spinner.position = SCNVector3(p.x - 5.5, 0, p.z + 8.0)
        group.addChildNode(spinner)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft painted wood + warm lights — bright HT midday.
    private static func polishGazeboMaterials(on root: SCNNode) {
        let names = [
            "htGazeboFrame", "htGazeboBenches", "htGazeboBaskets", "htGazeboLights",
            "htGazeboPath", "htGazeboPlanters", "htBirdFeeder", "htWindSpinner",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("bulb") || n.contains("glow") {
                        mat.lightingModel = .constant
                    } else if n.contains("foliage") || n.contains("basket") || n.contains("flower") {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.88)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
