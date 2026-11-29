import SceneKit
import UIKit

/// Soft HT SoftHighBuildPrimerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHighBuildPrimerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPDBlooms(on: root)
        addEPDStems(on: root)
        addEPDLeaves(on: root)
        addEPDBees(on: root)
        addEPDDew(on: root)
        addEPDGrass(on: root)
        addEPDButterfly(on: root)
        addEPDStone(on: root)
        addEPDSoil(on: root)
        addEPDCloth(on: root)
        addEPDBase(on: root)
        addEPDShadow(on: root)
        polishSoftHighBuildPrimerMossCrestMaterials(on: root)
    }

    private static func addEPDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHighBuildPrimerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPDStems(on root: SCNNode) {
        if root.childNode(withName: "htEPDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHighBuildPrimerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHighBuildPrimerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPDBees(on root: SCNNode) {
        if root.childNode(withName: "htEPDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHighBuildPrimerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPDDew(on root: SCNNode) {
        if root.childNode(withName: "htEPDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHighBuildPrimerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHighBuildPrimerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHighBuildPrimerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPDStone(on root: SCNNode) {
        if root.childNode(withName: "htEPDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHighBuildPrimerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHighBuildPrimerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHighBuildPrimerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPDBase(on root: SCNNode) {
        if root.childNode(withName: "htEPDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHighBuildPrimerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHighBuildPrimerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHighBuildPrimerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
