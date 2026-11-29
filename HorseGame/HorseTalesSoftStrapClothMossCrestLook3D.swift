import SceneKit
import UIKit

/// Soft HT SoftStrapClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNPBlooms(on: root)
        addKNPStems(on: root)
        addKNPLeaves(on: root)
        addKNPBees(on: root)
        addKNPDew(on: root)
        addKNPGrass(on: root)
        addKNPButterfly(on: root)
        addKNPStone(on: root)
        addKNPSoil(on: root)
        addKNPCloth(on: root)
        addKNPBase(on: root)
        addKNPShadow(on: root)
        polishSoftStrapClothMossCrestMaterials(on: root)
    }

    private static func addKNPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNPStems(on root: SCNNode) {
        if root.childNode(withName: "htKNPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNPBees(on root: SCNNode) {
        if root.childNode(withName: "htKNPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNPDew(on root: SCNNode) {
        if root.childNode(withName: "htKNPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNPGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNPStone(on root: SCNNode) {
        if root.childNode(withName: "htKNPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNPSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStrapClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNPCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStrapClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNPBase(on root: SCNNode) {
        if root.childNode(withName: "htKNPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStrapClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNPShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStrapClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
