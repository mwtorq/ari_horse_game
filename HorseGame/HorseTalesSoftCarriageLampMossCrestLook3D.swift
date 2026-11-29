import SceneKit
import UIKit

/// Soft HT SoftCarriageLampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarriageLampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSdxBlooms(on: root)
        addSdxStems(on: root)
        addSdxLeaves(on: root)
        addSdxBees(on: root)
        addSdxDew(on: root)
        addSdxGrass(on: root)
        addSdxButterfly(on: root)
        addSdxStone(on: root)
        addSdxSoil(on: root)
        addSdxCloth(on: root)
        addSdxBase(on: root)
        addSdxShadow(on: root)
        polishSoftCarriageLampMossCrestMaterials(on: root)
    }

    private static func addSdxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSdxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdxBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarriageLampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdxStems(on root: SCNNode) {
        if root.childNode(withName: "htSdxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdxStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarriageLampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSdxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdxLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarriageLampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSdxBees(on root: SCNNode) {
        if root.childNode(withName: "htSdxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdxBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarriageLampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdxDew(on root: SCNNode) {
        if root.childNode(withName: "htSdxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdxDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarriageLampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSdxGrass(on root: SCNNode) {
        if root.childNode(withName: "htSdxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdxGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarriageLampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSdxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSdxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdxButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarriageLampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdxStone(on root: SCNNode) {
        if root.childNode(withName: "htSdxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdxStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarriageLampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdxSoil(on root: SCNNode) {
        if root.childNode(withName: "htSdxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdxSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCarriageLampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdxCloth(on root: SCNNode) {
        if root.childNode(withName: "htSdxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdxCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCarriageLampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdxBase(on root: SCNNode) {
        if root.childNode(withName: "htSdxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdxBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCarriageLampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdxShadow(on root: SCNNode) {
        if root.childNode(withName: "htSdxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdxShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCarriageLampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarriageLampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
