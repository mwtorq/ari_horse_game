import SceneKit
import UIKit

/// Soft HT SoftMarchWindMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarchWindMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSbjBlooms(on: root)
        addSbjStems(on: root)
        addSbjLeaves(on: root)
        addSbjBees(on: root)
        addSbjDew(on: root)
        addSbjGrass(on: root)
        addSbjButterfly(on: root)
        addSbjStone(on: root)
        addSbjSoil(on: root)
        addSbjCloth(on: root)
        addSbjBase(on: root)
        addSbjShadow(on: root)
        polishSoftMarchWindMossCrestMaterials(on: root)
    }

    private static func addSbjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSbjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbjBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarchWindMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbjStems(on root: SCNNode) {
        if root.childNode(withName: "htSbjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbjStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarchWindMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSbjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbjLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarchWindMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSbjBees(on root: SCNNode) {
        if root.childNode(withName: "htSbjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbjBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarchWindMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbjDew(on root: SCNNode) {
        if root.childNode(withName: "htSbjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbjDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarchWindMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSbjGrass(on root: SCNNode) {
        if root.childNode(withName: "htSbjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbjGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarchWindMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSbjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSbjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbjButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarchWindMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbjStone(on root: SCNNode) {
        if root.childNode(withName: "htSbjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbjStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarchWindMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbjSoil(on root: SCNNode) {
        if root.childNode(withName: "htSbjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbjSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMarchWindMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbjCloth(on root: SCNNode) {
        if root.childNode(withName: "htSbjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbjCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMarchWindMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbjBase(on root: SCNNode) {
        if root.childNode(withName: "htSbjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbjBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMarchWindMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbjShadow(on root: SCNNode) {
        if root.childNode(withName: "htSbjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbjShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMarchWindMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarchWindMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
