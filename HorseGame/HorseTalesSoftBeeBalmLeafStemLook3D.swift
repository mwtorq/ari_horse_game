import SceneKit
import UIKit

/// Soft HT SoftBeeBalmLeafStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeeBalmLeafStemLook3D {

    static func applyAll(on root: SCNNode) {
        addBlsBlooms(on: root)
        addBlsStems(on: root)
        addBlsLeaves(on: root)
        addBlsBees(on: root)
        addBlsDew(on: root)
        addBlsGrass(on: root)
        addBlsButterfly(on: root)
        addBlsStone(on: root)
        addBlsSoil(on: root)
        addBlsCloth(on: root)
        addBlsBase(on: root)
        addBlsShadow(on: root)
        polishSoftBeeBalmLeafStemMaterials(on: root)
    }

    private static func addBlsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBlsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeeBalmLeafStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlsStems(on root: SCNNode) {
        if root.childNode(withName: "htBlsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeeBalmLeafStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBlsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeeBalmLeafStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.46)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBlsBees(on root: SCNNode) {
        if root.childNode(withName: "htBlsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeeBalmLeafStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlsDew(on root: SCNNode) {
        if root.childNode(withName: "htBlsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeeBalmLeafStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.56)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBlsGrass(on root: SCNNode) {
        if root.childNode(withName: "htBlsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeeBalmLeafStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.41)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBlsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBlsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeeBalmLeafStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlsStone(on root: SCNNode) {
        if root.childNode(withName: "htBlsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeeBalmLeafStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.66)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlsSoil(on root: SCNNode) {
        if root.childNode(withName: "htBlsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmLeafStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlsCloth(on root: SCNNode) {
        if root.childNode(withName: "htBlsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmLeafStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlsBase(on root: SCNNode) {
        if root.childNode(withName: "htBlsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmLeafStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlsShadow(on root: SCNNode) {
        if root.childNode(withName: "htBlsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmLeafStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeeBalmLeafStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
