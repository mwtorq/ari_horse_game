import SceneKit
import UIKit

/// Soft HT SoftMustard accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMustardLook3D {

    static func applyAll(on root: SCNNode) {
        addMstBlooms(on: root)
        addMstStems(on: root)
        addMstLeaves(on: root)
        addMstBees(on: root)
        addMstDew(on: root)
        addMstGrass(on: root)
        addMstButterfly(on: root)
        addMstStone(on: root)
        addMstSoil(on: root)
        addMstCloth(on: root)
        addMstBase(on: root)
        addMstShadow(on: root)
        polishSoftMustardMaterials(on: root)
    }

    private static func addMstBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMstBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMstBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMustardBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMstStems(on root: SCNNode) {
        if root.childNode(withName: "htMstStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMstStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMustardStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMstLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMstLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMstLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMustardLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMstBees(on root: SCNNode) {
        if root.childNode(withName: "htMstBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMstBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMustardBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMstDew(on root: SCNNode) {
        if root.childNode(withName: "htMstDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMstDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMustardDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMstGrass(on root: SCNNode) {
        if root.childNode(withName: "htMstGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMstGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMustardGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMstButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMstButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMstButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMustardButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMstStone(on root: SCNNode) {
        if root.childNode(withName: "htMstStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMstStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMustardStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMstSoil(on root: SCNNode) {
        if root.childNode(withName: "htMstSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMstSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMustardSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMstCloth(on root: SCNNode) {
        if root.childNode(withName: "htMstCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMstCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMustardCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMstBase(on root: SCNNode) {
        if root.childNode(withName: "htMstBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMstBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMustardBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMstShadow(on root: SCNNode) {
        if root.childNode(withName: "htMstShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMstShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMustardShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMustardMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
