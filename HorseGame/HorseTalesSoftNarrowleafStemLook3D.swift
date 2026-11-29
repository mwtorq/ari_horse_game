import SceneKit
import UIKit

/// Soft HT SoftNarrowleafStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNarrowleafStemLook3D {

    static func applyAll(on root: SCNNode) {
        addNrsBlooms(on: root)
        addNrsStems(on: root)
        addNrsLeaves(on: root)
        addNrsBees(on: root)
        addNrsDew(on: root)
        addNrsGrass(on: root)
        addNrsButterfly(on: root)
        addNrsStone(on: root)
        addNrsSoil(on: root)
        addNrsCloth(on: root)
        addNrsBase(on: root)
        addNrsShadow(on: root)
        polishSoftNarrowleafStemMaterials(on: root)
    }

    private static func addNrsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNrsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNarrowleafStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNrsStems(on root: SCNNode) {
        if root.childNode(withName: "htNrsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNarrowleafStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNrsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNrsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNarrowleafStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.43)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNrsBees(on root: SCNNode) {
        if root.childNode(withName: "htNrsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNarrowleafStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.58)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNrsDew(on root: SCNNode) {
        if root.childNode(withName: "htNrsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNarrowleafStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.53)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNrsGrass(on root: SCNNode) {
        if root.childNode(withName: "htNrsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNarrowleafStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.38)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNrsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNrsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNarrowleafStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNrsStone(on root: SCNNode) {
        if root.childNode(withName: "htNrsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNarrowleafStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.63)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNrsSoil(on root: SCNNode) {
        if root.childNode(withName: "htNrsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNarrowleafStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNrsCloth(on root: SCNNode) {
        if root.childNode(withName: "htNrsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNarrowleafStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNrsBase(on root: SCNNode) {
        if root.childNode(withName: "htNrsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNarrowleafStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNrsShadow(on root: SCNNode) {
        if root.childNode(withName: "htNrsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNarrowleafStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNarrowleafStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
