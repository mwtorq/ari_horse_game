import SceneKit
import UIKit

/// Soft HT SoftFerruleAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFerruleAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENTBlooms(on: root)
        addENTStems(on: root)
        addENTLeaves(on: root)
        addENTBees(on: root)
        addENTDew(on: root)
        addENTGrass(on: root)
        addENTButterfly(on: root)
        addENTStone(on: root)
        addENTSoil(on: root)
        addENTCloth(on: root)
        addENTBase(on: root)
        addENTShadow(on: root)
        polishSoftFerruleAirMossCrestMaterials(on: root)
    }

    private static func addENTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFerruleAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENTStems(on root: SCNNode) {
        if root.childNode(withName: "htENTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFerruleAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFerruleAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENTBees(on root: SCNNode) {
        if root.childNode(withName: "htENTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFerruleAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENTDew(on root: SCNNode) {
        if root.childNode(withName: "htENTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFerruleAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENTGrass(on root: SCNNode) {
        if root.childNode(withName: "htENTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFerruleAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFerruleAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENTStone(on root: SCNNode) {
        if root.childNode(withName: "htENTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFerruleAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENTSoil(on root: SCNNode) {
        if root.childNode(withName: "htENTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFerruleAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENTCloth(on root: SCNNode) {
        if root.childNode(withName: "htENTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFerruleAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENTBase(on root: SCNNode) {
        if root.childNode(withName: "htENTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFerruleAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENTShadow(on root: SCNNode) {
        if root.childNode(withName: "htENTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFerruleAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFerruleAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
