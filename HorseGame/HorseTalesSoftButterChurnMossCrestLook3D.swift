import SceneKit
import UIKit

/// Soft HT SoftButterChurnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButterChurnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addReqBlooms(on: root)
        addReqStems(on: root)
        addReqLeaves(on: root)
        addReqBees(on: root)
        addReqDew(on: root)
        addReqGrass(on: root)
        addReqButterfly(on: root)
        addReqStone(on: root)
        addReqSoil(on: root)
        addReqCloth(on: root)
        addReqBase(on: root)
        addReqShadow(on: root)
        polishSoftButterChurnMossCrestMaterials(on: root)
    }

    private static func addReqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htReqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReqBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softButterChurnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addReqStems(on root: SCNNode) {
        if root.childNode(withName: "htReqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReqStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softButterChurnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addReqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htReqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReqLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softButterChurnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addReqBees(on root: SCNNode) {
        if root.childNode(withName: "htReqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReqBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softButterChurnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addReqDew(on root: SCNNode) {
        if root.childNode(withName: "htReqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReqDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softButterChurnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addReqGrass(on root: SCNNode) {
        if root.childNode(withName: "htReqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReqGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softButterChurnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addReqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htReqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReqButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softButterChurnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addReqStone(on root: SCNNode) {
        if root.childNode(withName: "htReqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReqStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softButterChurnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addReqSoil(on root: SCNNode) {
        if root.childNode(withName: "htReqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReqSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softButterChurnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addReqCloth(on root: SCNNode) {
        if root.childNode(withName: "htReqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReqCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softButterChurnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addReqBase(on root: SCNNode) {
        if root.childNode(withName: "htReqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReqBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softButterChurnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addReqShadow(on root: SCNNode) {
        if root.childNode(withName: "htReqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReqShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softButterChurnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButterChurnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
