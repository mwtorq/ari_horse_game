import SceneKit
import UIKit

/// Soft HT SoftOswegoStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOswegoStemLook3D {

    static func applyAll(on root: SCNNode) {
        addOssBlooms(on: root)
        addOssStems(on: root)
        addOssLeaves(on: root)
        addOssBees(on: root)
        addOssDew(on: root)
        addOssGrass(on: root)
        addOssButterfly(on: root)
        addOssStone(on: root)
        addOssSoil(on: root)
        addOssCloth(on: root)
        addOssBase(on: root)
        addOssShadow(on: root)
        polishSoftOswegoStemMaterials(on: root)
    }

    private static func addOssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOssBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOswegoStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOssStems(on root: SCNNode) {
        if root.childNode(withName: "htOssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOssStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOswegoStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOssLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOswegoStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.43)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOssBees(on root: SCNNode) {
        if root.childNode(withName: "htOssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOssBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOswegoStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.58)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOssDew(on root: SCNNode) {
        if root.childNode(withName: "htOssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOssDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOswegoStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.53)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOssGrass(on root: SCNNode) {
        if root.childNode(withName: "htOssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOssGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOswegoStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.38)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOssButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOswegoStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOssStone(on root: SCNNode) {
        if root.childNode(withName: "htOssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOssStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOswegoStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.63)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOssSoil(on root: SCNNode) {
        if root.childNode(withName: "htOssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOssSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOswegoStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOssCloth(on root: SCNNode) {
        if root.childNode(withName: "htOssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOssCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOswegoStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOssBase(on root: SCNNode) {
        if root.childNode(withName: "htOssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOssBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOswegoStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOssShadow(on root: SCNNode) {
        if root.childNode(withName: "htOssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOssShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOswegoStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOswegoStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
