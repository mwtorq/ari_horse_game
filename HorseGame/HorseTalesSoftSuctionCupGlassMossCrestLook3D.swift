import SceneKit
import UIKit

/// Soft HT SoftSuctionCupGlassMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSuctionCupGlassMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESLBlooms(on: root)
        addESLStems(on: root)
        addESLLeaves(on: root)
        addESLBees(on: root)
        addESLDew(on: root)
        addESLGrass(on: root)
        addESLButterfly(on: root)
        addESLStone(on: root)
        addESLSoil(on: root)
        addESLCloth(on: root)
        addESLBase(on: root)
        addESLShadow(on: root)
        polishSoftSuctionCupGlassMossCrestMaterials(on: root)
    }

    private static func addESLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSuctionCupGlassMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESLStems(on root: SCNNode) {
        if root.childNode(withName: "htESLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSuctionCupGlassMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSuctionCupGlassMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESLBees(on root: SCNNode) {
        if root.childNode(withName: "htESLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSuctionCupGlassMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESLDew(on root: SCNNode) {
        if root.childNode(withName: "htESLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSuctionCupGlassMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESLGrass(on root: SCNNode) {
        if root.childNode(withName: "htESLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSuctionCupGlassMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSuctionCupGlassMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESLStone(on root: SCNNode) {
        if root.childNode(withName: "htESLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSuctionCupGlassMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESLSoil(on root: SCNNode) {
        if root.childNode(withName: "htESLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSuctionCupGlassMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESLCloth(on root: SCNNode) {
        if root.childNode(withName: "htESLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSuctionCupGlassMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESLBase(on root: SCNNode) {
        if root.childNode(withName: "htESLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSuctionCupGlassMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESLShadow(on root: SCNNode) {
        if root.childNode(withName: "htESLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSuctionCupGlassMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSuctionCupGlassMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
