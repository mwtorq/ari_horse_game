import SceneKit
import UIKit

/// Soft HT SoftSchoolBellMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSchoolBellMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUskBlooms(on: root)
        addUskStems(on: root)
        addUskLeaves(on: root)
        addUskBees(on: root)
        addUskDew(on: root)
        addUskGrass(on: root)
        addUskButterfly(on: root)
        addUskStone(on: root)
        addUskSoil(on: root)
        addUskCloth(on: root)
        addUskBase(on: root)
        addUskShadow(on: root)
        polishSoftSchoolBellMossCrestMaterials(on: root)
    }

    private static func addUskBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUskBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUskBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSchoolBellMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUskStems(on root: SCNNode) {
        if root.childNode(withName: "htUskStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUskStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSchoolBellMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUskLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUskLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUskLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSchoolBellMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUskBees(on root: SCNNode) {
        if root.childNode(withName: "htUskBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUskBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSchoolBellMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUskDew(on root: SCNNode) {
        if root.childNode(withName: "htUskDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUskDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSchoolBellMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUskGrass(on root: SCNNode) {
        if root.childNode(withName: "htUskGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUskGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSchoolBellMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUskButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUskButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUskButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSchoolBellMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUskStone(on root: SCNNode) {
        if root.childNode(withName: "htUskStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUskStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSchoolBellMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUskSoil(on root: SCNNode) {
        if root.childNode(withName: "htUskSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUskSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSchoolBellMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUskCloth(on root: SCNNode) {
        if root.childNode(withName: "htUskCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUskCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSchoolBellMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUskBase(on root: SCNNode) {
        if root.childNode(withName: "htUskBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUskBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSchoolBellMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUskShadow(on root: SCNNode) {
        if root.childNode(withName: "htUskShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUskShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSchoolBellMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSchoolBellMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
