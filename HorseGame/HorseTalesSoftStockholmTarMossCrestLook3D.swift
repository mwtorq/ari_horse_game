import SceneKit
import UIKit

/// Soft HT SoftStockholmTarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStockholmTarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJABlooms(on: root)
        addCJAStems(on: root)
        addCJALeaves(on: root)
        addCJABees(on: root)
        addCJADew(on: root)
        addCJAGrass(on: root)
        addCJAButterfly(on: root)
        addCJAStone(on: root)
        addCJASoil(on: root)
        addCJACloth(on: root)
        addCJABase(on: root)
        addCJAShadow(on: root)
        polishSoftStockholmTarMossCrestMaterials(on: root)
    }

    private static func addCJABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStockholmTarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJAStems(on root: SCNNode) {
        if root.childNode(withName: "htCJAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStockholmTarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStockholmTarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJABees(on root: SCNNode) {
        if root.childNode(withName: "htCJABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStockholmTarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJADew(on root: SCNNode) {
        if root.childNode(withName: "htCJADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStockholmTarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStockholmTarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStockholmTarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJAStone(on root: SCNNode) {
        if root.childNode(withName: "htCJAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStockholmTarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJASoil(on root: SCNNode) {
        if root.childNode(withName: "htCJASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStockholmTarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJACloth(on root: SCNNode) {
        if root.childNode(withName: "htCJACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStockholmTarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJABase(on root: SCNNode) {
        if root.childNode(withName: "htCJABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStockholmTarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStockholmTarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStockholmTarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
