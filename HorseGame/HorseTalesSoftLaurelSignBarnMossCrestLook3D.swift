import SceneKit
import UIKit

/// Soft HT SoftLaurelSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEFBlooms(on: root)
        addJEFStems(on: root)
        addJEFLeaves(on: root)
        addJEFBees(on: root)
        addJEFDew(on: root)
        addJEFGrass(on: root)
        addJEFButterfly(on: root)
        addJEFStone(on: root)
        addJEFSoil(on: root)
        addJEFCloth(on: root)
        addJEFBase(on: root)
        addJEFShadow(on: root)
        polishSoftLaurelSignBarnMossCrestMaterials(on: root)
    }

    private static func addJEFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEFStems(on root: SCNNode) {
        if root.childNode(withName: "htJEFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEFBees(on root: SCNNode) {
        if root.childNode(withName: "htJEFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEFDew(on root: SCNNode) {
        if root.childNode(withName: "htJEFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEFStone(on root: SCNNode) {
        if root.childNode(withName: "htJEFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJEFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLaurelSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJEFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLaurelSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEFBase(on root: SCNNode) {
        if root.childNode(withName: "htJEFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLaurelSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLaurelSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
