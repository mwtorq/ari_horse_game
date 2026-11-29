import SceneKit
import UIKit

/// Soft HT OvenMitt accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesOvenMittLook3D {

    static func applyAll(on root: SCNNode) {
        addMittBody(on: root)
        addMittPair(on: root)
        addMittHook(on: root)
        addMittPeg(on: root)
        addMittQuilt(on: root)
        addMittPan(on: root)
        addMittCloth(on: root)
        addMittThermo(on: root)
        addMittTray(on: root)
        addMittSteam(on: root)
        addMittFloor(on: root)
        addMittShadow(on: root)
        polishOvenMittMaterials(on: root)
    }

    private static func addMittBody(on root: SCNNode) {
        if root.childNode(withName: "htMittBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMittBody"
        let p = WorldCoords3D.place(.house)
        let m = GeometryKit3D.ovenMittBody()
        m.position = SCNVector3(p.x - 1.5, 0.15, p.z + 0.5)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addMittPair(on root: SCNNode) {
        if root.childNode(withName: "htMittPair", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMittPair"
        let p = WorldCoords3D.place(.house)
        let m = GeometryKit3D.ovenMittPair()
        m.position = SCNVector3(p.x - 1.35, 0.15, p.z + 0.65)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addMittHook(on root: SCNNode) {
        if root.childNode(withName: "htMittHook", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMittHook"
        let p = WorldCoords3D.place(.house)
        let h = GeometryKit3D.ovenMittHook()
        h.position = SCNVector3(p.x - 1.5, 0.35, p.z + 0.5)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addMittPeg(on root: SCNNode) {
        if root.childNode(withName: "htMittPeg", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMittPeg"
        let p = WorldCoords3D.place(.house)
        let peg = GeometryKit3D.ovenMittPeg()
        peg.position = SCNVector3(p.x - 1.5, 0.4, p.z + 0.5)
        group.addChildNode(peg)
        root.addChildNode(group)
    }

    private static func addMittQuilt(on root: SCNNode) {
        if root.childNode(withName: "htMittQuilt", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMittQuilt"
        let p = WorldCoords3D.place(.house)
        let q = GeometryKit3D.ovenMittQuilt()
        q.position = SCNVector3(p.x - 1.2, 0.1, p.z + 0.45)
        group.addChildNode(q)
        root.addChildNode(group)
    }

    private static func addMittPan(on root: SCNNode) {
        if root.childNode(withName: "htMittPan", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMittPan"
        let p = WorldCoords3D.place(.house)
        let pan = GeometryKit3D.ovenMittPan()
        pan.position = SCNVector3(p.x - 1.6, 0.1, p.z + 0.7)
        group.addChildNode(pan)
        root.addChildNode(group)
    }

    private static func addMittCloth(on root: SCNNode) {
        if root.childNode(withName: "htMittCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMittCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.ovenMittCloth()
        c.position = SCNVector3(p.x - 1.45, 0.06, p.z + 0.55)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addMittThermo(on root: SCNNode) {
        if root.childNode(withName: "htMittThermo", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMittThermo"
        let p = WorldCoords3D.place(.house)
        let t = GeometryKit3D.ovenMittThermometer()
        t.position = SCNVector3(p.x - 1.25, 0.18, p.z + 0.55)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addMittTray(on root: SCNNode) {
        if root.childNode(withName: "htMittTray", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMittTray"
        let p = WorldCoords3D.place(.house)
        let t = GeometryKit3D.ovenMittTray()
        t.position = SCNVector3(p.x - 1.45, 0.04, p.z + 0.55)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addMittSteam(on root: SCNNode) {
        if root.childNode(withName: "htMittSteam", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMittSteam"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.ovenMittSteam(index: i)
            s.position = SCNVector3(p.x - 1.6 + Float(i) * 0.05, 0.25 + Float(i) * 0.04, p.z + 0.7)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addMittFloor(on root: SCNNode) {
        if root.childNode(withName: "htMittFloor", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMittFloor"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.ovenMittFloor()
        b.position = SCNVector3(p.x - 1.45, 0.01, p.z + 0.55)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addMittShadow(on root: SCNNode) {
        if root.childNode(withName: "htMittShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMittShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.ovenMittShadow()
        sh.position = SCNVector3(p.x - 1.45, 0.005, p.z + 0.55)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishOvenMittMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
