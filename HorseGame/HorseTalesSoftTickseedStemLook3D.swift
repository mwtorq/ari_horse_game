import SceneKit
import UIKit

/// Soft HT SoftTickseedStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTickseedStemLook3D {

    static func applyAll(on root: SCNNode) {
        addTksBlooms(on: root)
        addTksStems(on: root)
        addTksLeaves(on: root)
        addTksBees(on: root)
        addTksDew(on: root)
        addTksGrass(on: root)
        addTksButterfly(on: root)
        addTksStone(on: root)
        addTksSoil(on: root)
        addTksCloth(on: root)
        addTksBase(on: root)
        addTksShadow(on: root)
        polishSoftTickseedStemMaterials(on: root)
    }

    private static func addTksBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTksBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTksBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTickseedStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTksStems(on root: SCNNode) {
        if root.childNode(withName: "htTksStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTksStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTickseedStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTksLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTksLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTksLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTickseedStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTksBees(on root: SCNNode) {
        if root.childNode(withName: "htTksBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTksBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTickseedStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTksDew(on root: SCNNode) {
        if root.childNode(withName: "htTksDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTksDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTickseedStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTksGrass(on root: SCNNode) {
        if root.childNode(withName: "htTksGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTksGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTickseedStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTksButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTksButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTksButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTickseedStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTksStone(on root: SCNNode) {
        if root.childNode(withName: "htTksStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTksStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTickseedStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTksSoil(on root: SCNNode) {
        if root.childNode(withName: "htTksSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTksSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTickseedStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTksCloth(on root: SCNNode) {
        if root.childNode(withName: "htTksCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTksCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTickseedStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTksBase(on root: SCNNode) {
        if root.childNode(withName: "htTksBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTksBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTickseedStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTksShadow(on root: SCNNode) {
        if root.childNode(withName: "htTksShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTksShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTickseedStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTickseedStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
