import SceneKit
import UIKit

/// Soft HT SoftGranuloseCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGranuloseCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBewBlooms(on: root)
        addBewStems(on: root)
        addBewLeaves(on: root)
        addBewBees(on: root)
        addBewDew(on: root)
        addBewGrass(on: root)
        addBewButterfly(on: root)
        addBewStone(on: root)
        addBewSoil(on: root)
        addBewCloth(on: root)
        addBewBase(on: root)
        addBewShadow(on: root)
        polishSoftGranuloseCrestMaterials(on: root)
    }

    private static func addBewBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBewBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBewBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGranuloseCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBewStems(on root: SCNNode) {
        if root.childNode(withName: "htBewStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBewStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGranuloseCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBewLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBewLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBewLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGranuloseCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBewBees(on root: SCNNode) {
        if root.childNode(withName: "htBewBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBewBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGranuloseCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBewDew(on root: SCNNode) {
        if root.childNode(withName: "htBewDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBewDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGranuloseCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBewGrass(on root: SCNNode) {
        if root.childNode(withName: "htBewGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBewGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGranuloseCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBewButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBewButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBewButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGranuloseCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBewStone(on root: SCNNode) {
        if root.childNode(withName: "htBewStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBewStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGranuloseCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBewSoil(on root: SCNNode) {
        if root.childNode(withName: "htBewSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBewSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGranuloseCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBewCloth(on root: SCNNode) {
        if root.childNode(withName: "htBewCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBewCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGranuloseCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBewBase(on root: SCNNode) {
        if root.childNode(withName: "htBewBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBewBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGranuloseCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBewShadow(on root: SCNNode) {
        if root.childNode(withName: "htBewShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBewShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGranuloseCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGranuloseCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
