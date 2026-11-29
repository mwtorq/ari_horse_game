import SceneKit
import UIKit

/// Soft HT SoftCrownTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHFBlooms(on: root)
        addJHFStems(on: root)
        addJHFLeaves(on: root)
        addJHFBees(on: root)
        addJHFDew(on: root)
        addJHFGrass(on: root)
        addJHFButterfly(on: root)
        addJHFStone(on: root)
        addJHFSoil(on: root)
        addJHFCloth(on: root)
        addJHFBase(on: root)
        addJHFShadow(on: root)
        polishSoftCrownTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJHFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHFStems(on root: SCNNode) {
        if root.childNode(withName: "htJHFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHFBees(on root: SCNNode) {
        if root.childNode(withName: "htJHFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHFDew(on root: SCNNode) {
        if root.childNode(withName: "htJHFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHFStone(on root: SCNNode) {
        if root.childNode(withName: "htJHFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrownTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrownTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHFBase(on root: SCNNode) {
        if root.childNode(withName: "htJHFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrownTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrownTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
