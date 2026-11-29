import SceneKit
import UIKit

/// Soft HT SoftHygrometerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHygrometerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBQBlooms(on: root)
        addEBQStems(on: root)
        addEBQLeaves(on: root)
        addEBQBees(on: root)
        addEBQDew(on: root)
        addEBQGrass(on: root)
        addEBQButterfly(on: root)
        addEBQStone(on: root)
        addEBQSoil(on: root)
        addEBQCloth(on: root)
        addEBQBase(on: root)
        addEBQShadow(on: root)
        polishSoftHygrometerMossCrestMaterials(on: root)
    }

    private static func addEBQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHygrometerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBQStems(on root: SCNNode) {
        if root.childNode(withName: "htEBQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHygrometerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHygrometerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBQBees(on root: SCNNode) {
        if root.childNode(withName: "htEBQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHygrometerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBQDew(on root: SCNNode) {
        if root.childNode(withName: "htEBQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHygrometerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHygrometerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHygrometerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBQStone(on root: SCNNode) {
        if root.childNode(withName: "htEBQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHygrometerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHygrometerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHygrometerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBQBase(on root: SCNNode) {
        if root.childNode(withName: "htEBQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHygrometerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHygrometerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHygrometerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
