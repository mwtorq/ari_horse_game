import SceneKit
import UIKit

/// Soft HT SoftCapLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXDBlooms(on: root)
        addJXDStems(on: root)
        addJXDLeaves(on: root)
        addJXDBees(on: root)
        addJXDDew(on: root)
        addJXDGrass(on: root)
        addJXDButterfly(on: root)
        addJXDStone(on: root)
        addJXDSoil(on: root)
        addJXDCloth(on: root)
        addJXDBase(on: root)
        addJXDShadow(on: root)
        polishSoftCapLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJXDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXDStems(on root: SCNNode) {
        if root.childNode(withName: "htJXDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXDBees(on root: SCNNode) {
        if root.childNode(withName: "htJXDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXDDew(on root: SCNNode) {
        if root.childNode(withName: "htJXDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXDStone(on root: SCNNode) {
        if root.childNode(withName: "htJXDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCapLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCapLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXDBase(on root: SCNNode) {
        if root.childNode(withName: "htJXDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCapLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCapLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
