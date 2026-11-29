import SceneKit
import UIKit

/// Soft HT SoftEmblemSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUFBlooms(on: root)
        addJUFStems(on: root)
        addJUFLeaves(on: root)
        addJUFBees(on: root)
        addJUFDew(on: root)
        addJUFGrass(on: root)
        addJUFButterfly(on: root)
        addJUFStone(on: root)
        addJUFSoil(on: root)
        addJUFCloth(on: root)
        addJUFBase(on: root)
        addJUFShadow(on: root)
        polishSoftEmblemSignBarnMossCrestMaterials(on: root)
    }

    private static func addJUFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUFStems(on root: SCNNode) {
        if root.childNode(withName: "htJUFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUFBees(on root: SCNNode) {
        if root.childNode(withName: "htJUFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUFDew(on root: SCNNode) {
        if root.childNode(withName: "htJUFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUFStone(on root: SCNNode) {
        if root.childNode(withName: "htJUFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEmblemSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEmblemSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUFBase(on root: SCNNode) {
        if root.childNode(withName: "htJUFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEmblemSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEmblemSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
