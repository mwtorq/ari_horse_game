import SceneKit
import UIKit

/// Soft HT SoftMagicCushionForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMagicCushionForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBABlooms(on: root)
        addFBAStems(on: root)
        addFBALeaves(on: root)
        addFBABees(on: root)
        addFBADew(on: root)
        addFBAGrass(on: root)
        addFBAButterfly(on: root)
        addFBAStone(on: root)
        addFBASoil(on: root)
        addFBACloth(on: root)
        addFBABase(on: root)
        addFBAShadow(on: root)
        polishSoftMagicCushionForgeMossCrestMaterials(on: root)
    }

    private static func addFBABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMagicCushionForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBAStems(on root: SCNNode) {
        if root.childNode(withName: "htFBAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMagicCushionForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMagicCushionForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBABees(on root: SCNNode) {
        if root.childNode(withName: "htFBABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMagicCushionForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBADew(on root: SCNNode) {
        if root.childNode(withName: "htFBADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMagicCushionForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMagicCushionForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMagicCushionForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBAStone(on root: SCNNode) {
        if root.childNode(withName: "htFBAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMagicCushionForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBASoil(on root: SCNNode) {
        if root.childNode(withName: "htFBASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMagicCushionForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBACloth(on root: SCNNode) {
        if root.childNode(withName: "htFBACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMagicCushionForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBABase(on root: SCNNode) {
        if root.childNode(withName: "htFBABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMagicCushionForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMagicCushionForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMagicCushionForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
