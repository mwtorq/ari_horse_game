import SceneKit
import UIKit

/// Soft HT SoftStarClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQFBlooms(on: root)
        addJQFStems(on: root)
        addJQFLeaves(on: root)
        addJQFBees(on: root)
        addJQFDew(on: root)
        addJQFGrass(on: root)
        addJQFButterfly(on: root)
        addJQFStone(on: root)
        addJQFSoil(on: root)
        addJQFCloth(on: root)
        addJQFBase(on: root)
        addJQFShadow(on: root)
        polishSoftStarClothMossCrestMaterials(on: root)
    }

    private static func addJQFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQFStems(on root: SCNNode) {
        if root.childNode(withName: "htJQFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQFBees(on root: SCNNode) {
        if root.childNode(withName: "htJQFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQFDew(on root: SCNNode) {
        if root.childNode(withName: "htJQFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQFStone(on root: SCNNode) {
        if root.childNode(withName: "htJQFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStarClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStarClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQFBase(on root: SCNNode) {
        if root.childNode(withName: "htJQFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStarClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStarClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
