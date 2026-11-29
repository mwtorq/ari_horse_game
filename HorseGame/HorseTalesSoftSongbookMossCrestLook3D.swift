import SceneKit
import UIKit

/// Soft HT SoftSongbookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSongbookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMkuBlooms(on: root)
        addMkuStems(on: root)
        addMkuLeaves(on: root)
        addMkuBees(on: root)
        addMkuDew(on: root)
        addMkuGrass(on: root)
        addMkuButterfly(on: root)
        addMkuStone(on: root)
        addMkuSoil(on: root)
        addMkuCloth(on: root)
        addMkuBase(on: root)
        addMkuShadow(on: root)
        polishSoftSongbookMossCrestMaterials(on: root)
    }

    private static func addMkuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMkuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkuBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSongbookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMkuStems(on root: SCNNode) {
        if root.childNode(withName: "htMkuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkuStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSongbookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMkuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMkuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkuLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSongbookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMkuBees(on root: SCNNode) {
        if root.childNode(withName: "htMkuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkuBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSongbookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMkuDew(on root: SCNNode) {
        if root.childNode(withName: "htMkuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkuDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSongbookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMkuGrass(on root: SCNNode) {
        if root.childNode(withName: "htMkuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkuGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSongbookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMkuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMkuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkuButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSongbookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMkuStone(on root: SCNNode) {
        if root.childNode(withName: "htMkuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkuStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSongbookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMkuSoil(on root: SCNNode) {
        if root.childNode(withName: "htMkuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkuSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSongbookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMkuCloth(on root: SCNNode) {
        if root.childNode(withName: "htMkuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkuCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSongbookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMkuBase(on root: SCNNode) {
        if root.childNode(withName: "htMkuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkuBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSongbookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMkuShadow(on root: SCNNode) {
        if root.childNode(withName: "htMkuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkuShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSongbookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSongbookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
