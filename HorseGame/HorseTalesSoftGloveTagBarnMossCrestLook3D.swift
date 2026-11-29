import SceneKit
import UIKit

/// Soft HT SoftGloveTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEIBlooms(on: root)
        addIEIStems(on: root)
        addIEILeaves(on: root)
        addIEIBees(on: root)
        addIEIDew(on: root)
        addIEIGrass(on: root)
        addIEIButterfly(on: root)
        addIEIStone(on: root)
        addIEISoil(on: root)
        addIEICloth(on: root)
        addIEIBase(on: root)
        addIEIShadow(on: root)
        polishSoftGloveTagBarnMossCrestMaterials(on: root)
    }

    private static func addIEIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEIStems(on root: SCNNode) {
        if root.childNode(withName: "htIEIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEIBees(on root: SCNNode) {
        if root.childNode(withName: "htIEIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEIDew(on root: SCNNode) {
        if root.childNode(withName: "htIEIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEIStone(on root: SCNNode) {
        if root.childNode(withName: "htIEIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEISoil(on root: SCNNode) {
        if root.childNode(withName: "htIEISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGloveTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEICloth(on root: SCNNode) {
        if root.childNode(withName: "htIEICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGloveTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEIBase(on root: SCNNode) {
        if root.childNode(withName: "htIEIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGloveTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGloveTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
