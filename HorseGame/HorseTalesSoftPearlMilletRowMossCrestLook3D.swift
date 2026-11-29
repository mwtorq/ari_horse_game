import SceneKit
import UIKit

/// Soft HT SoftPearlMilletRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPearlMilletRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAETBlooms(on: root)
        addAETStems(on: root)
        addAETLeaves(on: root)
        addAETBees(on: root)
        addAETDew(on: root)
        addAETGrass(on: root)
        addAETButterfly(on: root)
        addAETStone(on: root)
        addAETSoil(on: root)
        addAETCloth(on: root)
        addAETBase(on: root)
        addAETShadow(on: root)
        polishSoftPearlMilletRowMossCrestMaterials(on: root)
    }

    private static func addAETBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAETBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAETBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPearlMilletRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAETStems(on root: SCNNode) {
        if root.childNode(withName: "htAETStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAETStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPearlMilletRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAETLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAETLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAETLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPearlMilletRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAETBees(on root: SCNNode) {
        if root.childNode(withName: "htAETBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAETBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPearlMilletRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAETDew(on root: SCNNode) {
        if root.childNode(withName: "htAETDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAETDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPearlMilletRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAETGrass(on root: SCNNode) {
        if root.childNode(withName: "htAETGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAETGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPearlMilletRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAETButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAETButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAETButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPearlMilletRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAETStone(on root: SCNNode) {
        if root.childNode(withName: "htAETStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAETStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPearlMilletRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAETSoil(on root: SCNNode) {
        if root.childNode(withName: "htAETSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAETSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPearlMilletRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAETCloth(on root: SCNNode) {
        if root.childNode(withName: "htAETCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAETCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPearlMilletRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAETBase(on root: SCNNode) {
        if root.childNode(withName: "htAETBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAETBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPearlMilletRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAETShadow(on root: SCNNode) {
        if root.childNode(withName: "htAETShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAETShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPearlMilletRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPearlMilletRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
