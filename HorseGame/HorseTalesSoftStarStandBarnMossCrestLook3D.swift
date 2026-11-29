import SceneKit
import UIKit

/// Soft HT SoftStarStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRBBlooms(on: root)
        addJRBStems(on: root)
        addJRBLeaves(on: root)
        addJRBBees(on: root)
        addJRBDew(on: root)
        addJRBGrass(on: root)
        addJRBButterfly(on: root)
        addJRBStone(on: root)
        addJRBSoil(on: root)
        addJRBCloth(on: root)
        addJRBBase(on: root)
        addJRBShadow(on: root)
        polishSoftStarStandBarnMossCrestMaterials(on: root)
    }

    private static func addJRBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRBStems(on root: SCNNode) {
        if root.childNode(withName: "htJRBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRBBees(on root: SCNNode) {
        if root.childNode(withName: "htJRBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRBDew(on root: SCNNode) {
        if root.childNode(withName: "htJRBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRBStone(on root: SCNNode) {
        if root.childNode(withName: "htJRBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRBBase(on root: SCNNode) {
        if root.childNode(withName: "htJRBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
