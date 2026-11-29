import SceneKit
import UIKit

/// Soft HT SoftSashPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITDBlooms(on: root)
        addITDStems(on: root)
        addITDLeaves(on: root)
        addITDBees(on: root)
        addITDDew(on: root)
        addITDGrass(on: root)
        addITDButterfly(on: root)
        addITDStone(on: root)
        addITDSoil(on: root)
        addITDCloth(on: root)
        addITDBase(on: root)
        addITDShadow(on: root)
        polishSoftSashPegBarnMossCrestMaterials(on: root)
    }

    private static func addITDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITDStems(on root: SCNNode) {
        if root.childNode(withName: "htITDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITDBees(on root: SCNNode) {
        if root.childNode(withName: "htITDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITDDew(on root: SCNNode) {
        if root.childNode(withName: "htITDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITDGrass(on root: SCNNode) {
        if root.childNode(withName: "htITDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITDStone(on root: SCNNode) {
        if root.childNode(withName: "htITDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITDSoil(on root: SCNNode) {
        if root.childNode(withName: "htITDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSashPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITDCloth(on root: SCNNode) {
        if root.childNode(withName: "htITDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSashPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITDBase(on root: SCNNode) {
        if root.childNode(withName: "htITDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSashPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITDShadow(on root: SCNNode) {
        if root.childNode(withName: "htITDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSashPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
