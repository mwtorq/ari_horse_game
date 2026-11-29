import SceneKit
import UIKit

/// Soft HT SoftStirrupIronRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupIronRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKPBlooms(on: root)
        addGKPStems(on: root)
        addGKPLeaves(on: root)
        addGKPBees(on: root)
        addGKPDew(on: root)
        addGKPGrass(on: root)
        addGKPButterfly(on: root)
        addGKPStone(on: root)
        addGKPSoil(on: root)
        addGKPCloth(on: root)
        addGKPBase(on: root)
        addGKPShadow(on: root)
        polishSoftStirrupIronRaceMossCrestMaterials(on: root)
    }

    private static func addGKPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupIronRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKPStems(on root: SCNNode) {
        if root.childNode(withName: "htGKPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupIronRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupIronRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKPBees(on root: SCNNode) {
        if root.childNode(withName: "htGKPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupIronRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKPDew(on root: SCNNode) {
        if root.childNode(withName: "htGKPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupIronRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupIronRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupIronRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKPStone(on root: SCNNode) {
        if root.childNode(withName: "htGKPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupIronRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupIronRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupIronRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKPBase(on root: SCNNode) {
        if root.childNode(withName: "htGKPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupIronRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupIronRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupIronRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
