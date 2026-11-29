import SceneKit
import UIKit

/// Soft HT SoftGloveSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIENBlooms(on: root)
        addIENStems(on: root)
        addIENLeaves(on: root)
        addIENBees(on: root)
        addIENDew(on: root)
        addIENGrass(on: root)
        addIENButterfly(on: root)
        addIENStone(on: root)
        addIENSoil(on: root)
        addIENCloth(on: root)
        addIENBase(on: root)
        addIENShadow(on: root)
        polishSoftGloveSignBarnMossCrestMaterials(on: root)
    }

    private static func addIENBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIENBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIENBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIENStems(on root: SCNNode) {
        if root.childNode(withName: "htIENStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIENStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIENLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIENLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIENLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIENBees(on root: SCNNode) {
        if root.childNode(withName: "htIENBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIENBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIENDew(on root: SCNNode) {
        if root.childNode(withName: "htIENDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIENDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIENGrass(on root: SCNNode) {
        if root.childNode(withName: "htIENGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIENGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIENButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIENButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIENButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIENStone(on root: SCNNode) {
        if root.childNode(withName: "htIENStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIENStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIENSoil(on root: SCNNode) {
        if root.childNode(withName: "htIENSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIENSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGloveSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIENCloth(on root: SCNNode) {
        if root.childNode(withName: "htIENCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIENCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGloveSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIENBase(on root: SCNNode) {
        if root.childNode(withName: "htIENBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIENBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGloveSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIENShadow(on root: SCNNode) {
        if root.childNode(withName: "htIENShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIENShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGloveSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
