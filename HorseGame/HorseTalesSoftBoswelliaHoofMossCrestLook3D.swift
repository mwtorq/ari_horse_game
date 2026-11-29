import SceneKit
import UIKit

/// Soft HT SoftBoswelliaHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoswelliaHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFETBlooms(on: root)
        addFETStems(on: root)
        addFETLeaves(on: root)
        addFETBees(on: root)
        addFETDew(on: root)
        addFETGrass(on: root)
        addFETButterfly(on: root)
        addFETStone(on: root)
        addFETSoil(on: root)
        addFETCloth(on: root)
        addFETBase(on: root)
        addFETShadow(on: root)
        polishSoftBoswelliaHoofMossCrestMaterials(on: root)
    }

    private static func addFETBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFETBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFETBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoswelliaHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFETStems(on root: SCNNode) {
        if root.childNode(withName: "htFETStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFETStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoswelliaHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFETLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFETLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFETLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoswelliaHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFETBees(on root: SCNNode) {
        if root.childNode(withName: "htFETBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFETBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoswelliaHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFETDew(on root: SCNNode) {
        if root.childNode(withName: "htFETDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFETDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoswelliaHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFETGrass(on root: SCNNode) {
        if root.childNode(withName: "htFETGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFETGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoswelliaHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFETButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFETButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFETButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoswelliaHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFETStone(on root: SCNNode) {
        if root.childNode(withName: "htFETStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFETStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoswelliaHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFETSoil(on root: SCNNode) {
        if root.childNode(withName: "htFETSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFETSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoswelliaHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFETCloth(on root: SCNNode) {
        if root.childNode(withName: "htFETCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFETCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoswelliaHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFETBase(on root: SCNNode) {
        if root.childNode(withName: "htFETBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFETBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoswelliaHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFETShadow(on root: SCNNode) {
        if root.childNode(withName: "htFETShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFETShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoswelliaHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoswelliaHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
