import SceneKit
import UIKit

/// Soft HT SoftBeeBalmStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeeBalmStemLook3D {

    static func applyAll(on root: SCNNode) {
        addBbeBlooms(on: root)
        addBbeStems(on: root)
        addBbeLeaves(on: root)
        addBbeBees(on: root)
        addBbeDew(on: root)
        addBbeGrass(on: root)
        addBbeButterfly(on: root)
        addBbeStone(on: root)
        addBbeSoil(on: root)
        addBbeCloth(on: root)
        addBbeBase(on: root)
        addBbeShadow(on: root)
        polishSoftBeeBalmStemMaterials(on: root)
    }

    private static func addBbeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbeBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeeBalmStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbeStems(on root: SCNNode) {
        if root.childNode(withName: "htBbeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbeStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeeBalmStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbeLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeeBalmStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.41)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbeBees(on root: SCNNode) {
        if root.childNode(withName: "htBbeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbeBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeeBalmStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.56)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbeDew(on root: SCNNode) {
        if root.childNode(withName: "htBbeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbeDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeeBalmStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.51)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbeGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbeGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeeBalmStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.36)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbeButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeeBalmStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbeStone(on root: SCNNode) {
        if root.childNode(withName: "htBbeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbeStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeeBalmStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.61)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbeSoil(on root: SCNNode) {
        if root.childNode(withName: "htBbeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbeSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbeCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbeCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbeBase(on root: SCNNode) {
        if root.childNode(withName: "htBbeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbeBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbeShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbeShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeeBalmStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
