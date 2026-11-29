import SceneKit
import UIKit

/// Soft HT SoftTriggerSnapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTriggerSnapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOOBlooms(on: root)
        addCOOStems(on: root)
        addCOOLeaves(on: root)
        addCOOBees(on: root)
        addCOODew(on: root)
        addCOOGrass(on: root)
        addCOOButterfly(on: root)
        addCOOStone(on: root)
        addCOOSoil(on: root)
        addCOOCloth(on: root)
        addCOOBase(on: root)
        addCOOShadow(on: root)
        polishSoftTriggerSnapMossCrestMaterials(on: root)
    }

    private static func addCOOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTriggerSnapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOOStems(on root: SCNNode) {
        if root.childNode(withName: "htCOOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTriggerSnapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTriggerSnapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOOBees(on root: SCNNode) {
        if root.childNode(withName: "htCOOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTriggerSnapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOODew(on root: SCNNode) {
        if root.childNode(withName: "htCOODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTriggerSnapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTriggerSnapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTriggerSnapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOOStone(on root: SCNNode) {
        if root.childNode(withName: "htCOOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTriggerSnapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTriggerSnapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTriggerSnapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOOBase(on root: SCNNode) {
        if root.childNode(withName: "htCOOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTriggerSnapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTriggerSnapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTriggerSnapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
