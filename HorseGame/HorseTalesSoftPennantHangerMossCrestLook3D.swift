import SceneKit
import UIKit

/// Soft HT SoftPennantHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVTBlooms(on: root)
        addIVTStems(on: root)
        addIVTLeaves(on: root)
        addIVTBees(on: root)
        addIVTDew(on: root)
        addIVTGrass(on: root)
        addIVTButterfly(on: root)
        addIVTStone(on: root)
        addIVTSoil(on: root)
        addIVTCloth(on: root)
        addIVTBase(on: root)
        addIVTShadow(on: root)
        polishSoftPennantHangerMossCrestMaterials(on: root)
    }

    private static func addIVTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVTStems(on root: SCNNode) {
        if root.childNode(withName: "htIVTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVTBees(on root: SCNNode) {
        if root.childNode(withName: "htIVTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVTDew(on root: SCNNode) {
        if root.childNode(withName: "htIVTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVTGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVTStone(on root: SCNNode) {
        if root.childNode(withName: "htIVTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVTSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPennantHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVTCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPennantHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVTBase(on root: SCNNode) {
        if root.childNode(withName: "htIVTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPennantHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVTShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPennantHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
