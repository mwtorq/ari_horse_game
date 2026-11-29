import SceneKit
import UIKit

/// Soft HT CupPlant accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCupPlantLook3D {

    static func applyAll(on root: SCNNode) {
        addCplBlooms(on: root)
        addCplStems(on: root)
        addCplLeaves(on: root)
        addCplBees(on: root)
        addCplDew(on: root)
        addCplGrass(on: root)
        addCplButterfly(on: root)
        addCplStone(on: root)
        addCplSoil(on: root)
        addCplCloth(on: root)
        addCplBase(on: root)
        addCplShadow(on: root)
        polishCupPlantMaterials(on: root)
    }

    private static func addCplBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCplBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCplBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.cupPlantBloom(index: i)
            b.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.3, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCplStems(on root: SCNNode) {
        if root.childNode(withName: "htCplStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCplStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.cupPlantStem(index: i)
            st.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.15, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCplLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCplLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCplLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.cupPlantLeaf(index: i)
            l.position = SCNVector3(p.x + 0.4 + Float(i) * 0.12, 0.33, p.z + 0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCplBees(on root: SCNNode) {
        if root.childNode(withName: "htCplBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCplBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.cupPlantBee(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.12, 0.4, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCplDew(on root: SCNNode) {
        if root.childNode(withName: "htCplDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCplDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.cupPlantDew(index: i)
            d.position = SCNVector3(p.x + 0.5 + Float(i) * 0.08, 0.16, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCplGrass(on root: SCNNode) {
        if root.childNode(withName: "htCplGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCplGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.cupPlantGrass(index: i)
            g.position = SCNVector3(p.x + 0.35 + Float(i) * 0.1, 0.32, p.z + 0.3)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCplButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCplButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCplButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.cupPlantButterfly(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.2, 0.46, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCplStone(on root: SCNNode) {
        if root.childNode(withName: "htCplStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCplStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.cupPlantStone(index: i)
            st.position = SCNVector3(p.x + 0.3 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCplSoil(on root: SCNNode) {
        if root.childNode(withName: "htCplSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCplSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.cupPlantSoil()
        so.position = SCNVector3(p.x + 0.6, 0.03, p.z + 0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addCplCloth(on root: SCNNode) {
        if root.childNode(withName: "htCplCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCplCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.cupPlantCloth()
        c.position = SCNVector3(p.x + 0.6, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCplBase(on root: SCNNode) {
        if root.childNode(withName: "htCplBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCplBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.cupPlantBase()
        b.position = SCNVector3(p.x + 0.6, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCplShadow(on root: SCNNode) {
        if root.childNode(withName: "htCplShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCplShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.cupPlantShadow()
        sh.position = SCNVector3(p.x + 0.6, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCupPlantMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
