import SceneKit
import UIKit

/// Soft HT SoftFiberglassCastMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFiberglassCastMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJLBlooms(on: root)
        addCJLStems(on: root)
        addCJLLeaves(on: root)
        addCJLBees(on: root)
        addCJLDew(on: root)
        addCJLGrass(on: root)
        addCJLButterfly(on: root)
        addCJLStone(on: root)
        addCJLSoil(on: root)
        addCJLCloth(on: root)
        addCJLBase(on: root)
        addCJLShadow(on: root)
        polishSoftFiberglassCastMossCrestMaterials(on: root)
    }

    private static func addCJLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJLBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFiberglassCastMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJLStems(on root: SCNNode) {
        if root.childNode(withName: "htCJLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJLStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFiberglassCastMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJLLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFiberglassCastMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJLBees(on root: SCNNode) {
        if root.childNode(withName: "htCJLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJLBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFiberglassCastMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJLDew(on root: SCNNode) {
        if root.childNode(withName: "htCJLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJLDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFiberglassCastMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJLGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFiberglassCastMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJLButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFiberglassCastMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJLStone(on root: SCNNode) {
        if root.childNode(withName: "htCJLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJLStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFiberglassCastMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJLSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFiberglassCastMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJLCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFiberglassCastMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJLBase(on root: SCNNode) {
        if root.childNode(withName: "htCJLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJLBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFiberglassCastMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJLShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFiberglassCastMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFiberglassCastMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
