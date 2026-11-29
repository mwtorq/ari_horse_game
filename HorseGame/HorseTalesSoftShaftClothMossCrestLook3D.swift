import SceneKit
import UIKit

/// Soft HT SoftShaftClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGFBlooms(on: root)
        addKGFStems(on: root)
        addKGFLeaves(on: root)
        addKGFBees(on: root)
        addKGFDew(on: root)
        addKGFGrass(on: root)
        addKGFButterfly(on: root)
        addKGFStone(on: root)
        addKGFSoil(on: root)
        addKGFCloth(on: root)
        addKGFBase(on: root)
        addKGFShadow(on: root)
        polishSoftShaftClothMossCrestMaterials(on: root)
    }

    private static func addKGFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGFStems(on root: SCNNode) {
        if root.childNode(withName: "htKGFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGFBees(on root: SCNNode) {
        if root.childNode(withName: "htKGFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGFDew(on root: SCNNode) {
        if root.childNode(withName: "htKGFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGFGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGFStone(on root: SCNNode) {
        if root.childNode(withName: "htKGFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGFSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShaftClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGFCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShaftClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGFBase(on root: SCNNode) {
        if root.childNode(withName: "htKGFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShaftClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGFShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShaftClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
