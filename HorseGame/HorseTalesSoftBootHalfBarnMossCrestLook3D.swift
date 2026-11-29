import SceneKit
import UIKit

/// Soft HT SoftBootHalfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootHalfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFDBlooms(on: root)
        addIFDStems(on: root)
        addIFDLeaves(on: root)
        addIFDBees(on: root)
        addIFDDew(on: root)
        addIFDGrass(on: root)
        addIFDButterfly(on: root)
        addIFDStone(on: root)
        addIFDSoil(on: root)
        addIFDCloth(on: root)
        addIFDBase(on: root)
        addIFDShadow(on: root)
        polishSoftBootHalfBarnMossCrestMaterials(on: root)
    }

    private static func addIFDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootHalfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFDStems(on root: SCNNode) {
        if root.childNode(withName: "htIFDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootHalfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootHalfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFDBees(on root: SCNNode) {
        if root.childNode(withName: "htIFDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootHalfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFDDew(on root: SCNNode) {
        if root.childNode(withName: "htIFDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootHalfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootHalfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootHalfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFDStone(on root: SCNNode) {
        if root.childNode(withName: "htIFDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootHalfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootHalfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootHalfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFDBase(on root: SCNNode) {
        if root.childNode(withName: "htIFDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootHalfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootHalfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootHalfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
