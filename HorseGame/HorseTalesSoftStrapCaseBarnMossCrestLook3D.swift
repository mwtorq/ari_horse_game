import SceneKit
import UIKit

/// Soft HT SoftStrapCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOCBlooms(on: root)
        addKOCStems(on: root)
        addKOCLeaves(on: root)
        addKOCBees(on: root)
        addKOCDew(on: root)
        addKOCGrass(on: root)
        addKOCButterfly(on: root)
        addKOCStone(on: root)
        addKOCSoil(on: root)
        addKOCCloth(on: root)
        addKOCBase(on: root)
        addKOCShadow(on: root)
        polishSoftStrapCaseBarnMossCrestMaterials(on: root)
    }

    private static func addKOCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOCStems(on root: SCNNode) {
        if root.childNode(withName: "htKOCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOCBees(on root: SCNNode) {
        if root.childNode(withName: "htKOCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOCDew(on root: SCNNode) {
        if root.childNode(withName: "htKOCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOCGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOCStone(on root: SCNNode) {
        if root.childNode(withName: "htKOCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOCSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStrapCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOCCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStrapCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOCBase(on root: SCNNode) {
        if root.childNode(withName: "htKOCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStrapCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOCShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStrapCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
