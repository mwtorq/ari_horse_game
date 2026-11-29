import SceneKit
import UIKit

/// Soft HT SoftSolitaryBeeBlockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSolitaryBeeBlockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRSBlooms(on: root)
        addDRSStems(on: root)
        addDRSLeaves(on: root)
        addDRSBees(on: root)
        addDRSDew(on: root)
        addDRSGrass(on: root)
        addDRSButterfly(on: root)
        addDRSStone(on: root)
        addDRSSoil(on: root)
        addDRSCloth(on: root)
        addDRSBase(on: root)
        addDRSShadow(on: root)
        polishSoftSolitaryBeeBlockMossCrestMaterials(on: root)
    }

    private static func addDRSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSolitaryBeeBlockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRSStems(on root: SCNNode) {
        if root.childNode(withName: "htDRSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSolitaryBeeBlockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSolitaryBeeBlockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRSBees(on root: SCNNode) {
        if root.childNode(withName: "htDRSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSolitaryBeeBlockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRSDew(on root: SCNNode) {
        if root.childNode(withName: "htDRSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSolitaryBeeBlockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSolitaryBeeBlockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSolitaryBeeBlockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRSStone(on root: SCNNode) {
        if root.childNode(withName: "htDRSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSolitaryBeeBlockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSolitaryBeeBlockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSolitaryBeeBlockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRSBase(on root: SCNNode) {
        if root.childNode(withName: "htDRSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSolitaryBeeBlockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSolitaryBeeBlockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSolitaryBeeBlockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
