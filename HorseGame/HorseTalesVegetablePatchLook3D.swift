import SceneKit
import UIKit

/// Soft HT vegetablepatch accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesVegetablePatchLook3D {

    static func applyAll(on root: SCNNode) {
        addBeds(on: root)
        addTomatoes(on: root)
        addLettuce(on: root)
        addCarrots(on: root)
        addPeppers(on: root)
        addStick(on: root)
        addCan(on: root)
        addPath(on: root)
        addLabels(on: root)
        addMulch(on: root)
        addFence(on: root)
        addCabbage(on: root)
        polishVegetablePatchMaterials(on: root)
    }

    private static func addBeds(on root: SCNNode) {
        if root.childNode(withName: "htVegBeds", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htVegBeds"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let bed = GeometryKit3D.vegRaisedBed(index: i)
            bed.position = SCNVector3(p.x - 1.5 + Float(i) * 1.8, 0, p.z + 1.0)
            group.addChildNode(bed)
        }
        root.addChildNode(group)
    }

    private static func addTomatoes(on root: SCNNode) {
        if root.childNode(withName: "htVegTomatoes", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htVegTomatoes"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let t = GeometryKit3D.vegTomatoPlant(index: i)
            t.position = SCNVector3(p.x - 1.2 + Float(i) * 0.35, 0.22, p.z + 1.0)
            group.addChildNode(t)
        }
        root.addChildNode(group)
    }

    private static func addLettuce(on root: SCNNode) {
        if root.childNode(withName: "htVegLettuce", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htVegLettuce"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let l = GeometryKit3D.vegLettuceHead(index: i)
            l.position = SCNVector3(p.x + 0.4 + Float(i) * 0.3, 0.22, p.z + 1.0)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addCarrots(on root: SCNNode) {
        if root.childNode(withName: "htVegCarrots", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htVegCarrots"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let c = GeometryKit3D.vegCarrotTop(index: i)
            c.position = SCNVector3(p.x + 2.0 + Float(i) * 0.2, 0.22, p.z + 0.9)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addPeppers(on root: SCNNode) {
        if root.childNode(withName: "htVegPeppers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htVegPeppers"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let pe = GeometryKit3D.vegPepperPlant(index: i)
            pe.position = SCNVector3(p.x - 1.0 + Float(i) * 0.4, 0.22, p.z + 1.2)
            group.addChildNode(pe)
        }
        root.addChildNode(group)
    }

    private static func addStick(on root: SCNNode) {
        if root.childNode(withName: "htVegStick", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htVegStick"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.vegScareStick()
        s.position = SCNVector3(p.x + 0.5, 0, p.z + 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addCan(on root: SCNNode) {
        if root.childNode(withName: "htVegCan", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htVegCan"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.vegWateringCan()
        c.position = SCNVector3(p.x - 2.0, 0, p.z + 1.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htVegPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htVegPath"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let s = GeometryKit3D.vegPathStone(index: i)
            s.position = SCNVector3(p.x - 1.0 + Float(i) * 0.4, 0, p.z + 1.8)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addLabels(on root: SCNNode) {
        if root.childNode(withName: "htVegLabels", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htVegLabels"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let l = GeometryKit3D.vegLabelStake(index: i)
            l.position = SCNVector3(p.x - 1.5 + Float(i) * 1.8, 0, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addMulch(on root: SCNNode) {
        if root.childNode(withName: "htVegMulch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htVegMulch"
        let p = WorldCoords3D.place(.gardenPlots)
        let m = GeometryKit3D.vegMulchPile()
        m.position = SCNVector3(p.x + 3.2, 0, p.z + 1.2)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addFence(on root: SCNNode) {
        if root.childNode(withName: "htVegFence", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htVegFence"
        let p = WorldCoords3D.place(.gardenPlots)
        let f = GeometryKit3D.vegFenceSection()
        f.position = SCNVector3(p.x + 0.5, 0, p.z + 0.2)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addCabbage(on root: SCNNode) {
        if root.childNode(withName: "htVegCabbage", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htVegCabbage"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let c = GeometryKit3D.vegCabbage(index: i)
            c.position = SCNVector3(p.x + 0.6 + Float(i) * 0.35, 0.22, p.z + 1.15)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func polishVegetablePatchMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htVegBeds",
            "htVegTomatoes",
            "htVegLettuce",
            "htVegCarrots",
            "htVegPeppers",
            "htVegStick",
            "htVegCan",
            "htVegPath",
            "htVegLabels",
            "htVegMulch",
            "htVegFence",
            "htVegCabbage",
        ]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, names.contains(n) || n.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            if let m = node.geometry?.firstMaterial {
                m.roughness.contents = NSNumber(value: max((m.roughness.contents as? NSNumber)?.doubleValue ?? 0.75, 0.55))
            }
        }
    }
}
