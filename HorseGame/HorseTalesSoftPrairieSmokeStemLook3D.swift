import SceneKit
import UIKit

/// Soft HT SoftPrairieSmokeStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieSmokeStemLook3D {

    static func applyAll(on root: SCNNode) {
        addPssBlooms(on: root)
        addPssStems(on: root)
        addPssLeaves(on: root)
        addPssBees(on: root)
        addPssDew(on: root)
        addPssGrass(on: root)
        addPssButterfly(on: root)
        addPssStone(on: root)
        addPssSoil(on: root)
        addPssCloth(on: root)
        addPssBase(on: root)
        addPssShadow(on: root)
        polishSoftPrairieSmokeStemMaterials(on: root)
    }

    private static func addPssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPssBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieSmokeStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPssStems(on root: SCNNode) {
        if root.childNode(withName: "htPssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPssStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieSmokeStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPssLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieSmokeStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.54)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPssBees(on root: SCNNode) {
        if root.childNode(withName: "htPssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPssBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieSmokeStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPssDew(on root: SCNNode) {
        if root.childNode(withName: "htPssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPssDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieSmokeStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.64)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPssGrass(on root: SCNNode) {
        if root.childNode(withName: "htPssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPssGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieSmokeStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.49)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPssButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieSmokeStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.74)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPssStone(on root: SCNNode) {
        if root.childNode(withName: "htPssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPssStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieSmokeStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.74)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPssSoil(on root: SCNNode) {
        if root.childNode(withName: "htPssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPssSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieSmokeStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPssCloth(on root: SCNNode) {
        if root.childNode(withName: "htPssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPssCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieSmokeStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPssBase(on root: SCNNode) {
        if root.childNode(withName: "htPssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPssBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieSmokeStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPssShadow(on root: SCNNode) {
        if root.childNode(withName: "htPssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPssShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieSmokeStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieSmokeStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
