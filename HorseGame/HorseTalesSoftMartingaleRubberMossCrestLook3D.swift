import SceneKit
import UIKit

/// Soft HT SoftMartingaleRubberMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleRubberMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYSBlooms(on: root)
        addHYSStems(on: root)
        addHYSLeaves(on: root)
        addHYSBees(on: root)
        addHYSDew(on: root)
        addHYSGrass(on: root)
        addHYSButterfly(on: root)
        addHYSStone(on: root)
        addHYSSoil(on: root)
        addHYSCloth(on: root)
        addHYSBase(on: root)
        addHYSShadow(on: root)
        polishSoftMartingaleRubberMossCrestMaterials(on: root)
    }

    private static func addHYSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleRubberMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYSStems(on root: SCNNode) {
        if root.childNode(withName: "htHYSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleRubberMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleRubberMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYSBees(on root: SCNNode) {
        if root.childNode(withName: "htHYSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleRubberMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYSDew(on root: SCNNode) {
        if root.childNode(withName: "htHYSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleRubberMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleRubberMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleRubberMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYSStone(on root: SCNNode) {
        if root.childNode(withName: "htHYSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleRubberMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMartingaleRubberMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMartingaleRubberMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYSBase(on root: SCNNode) {
        if root.childNode(withName: "htHYSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMartingaleRubberMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMartingaleRubberMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleRubberMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
