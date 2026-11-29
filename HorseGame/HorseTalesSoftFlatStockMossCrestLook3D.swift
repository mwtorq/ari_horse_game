import SceneKit
import UIKit

/// Soft HT SoftFlatStockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlatStockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCECBlooms(on: root)
        addCECStems(on: root)
        addCECLeaves(on: root)
        addCECBees(on: root)
        addCECDew(on: root)
        addCECGrass(on: root)
        addCECButterfly(on: root)
        addCECStone(on: root)
        addCECSoil(on: root)
        addCECCloth(on: root)
        addCECBase(on: root)
        addCECShadow(on: root)
        polishSoftFlatStockMossCrestMaterials(on: root)
    }

    private static func addCECBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCECBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCECBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlatStockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCECStems(on root: SCNNode) {
        if root.childNode(withName: "htCECStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCECStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlatStockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCECLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCECLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCECLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlatStockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCECBees(on root: SCNNode) {
        if root.childNode(withName: "htCECBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCECBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlatStockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCECDew(on root: SCNNode) {
        if root.childNode(withName: "htCECDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCECDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlatStockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCECGrass(on root: SCNNode) {
        if root.childNode(withName: "htCECGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCECGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlatStockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCECButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCECButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCECButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlatStockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCECStone(on root: SCNNode) {
        if root.childNode(withName: "htCECStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCECStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlatStockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCECSoil(on root: SCNNode) {
        if root.childNode(withName: "htCECSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCECSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlatStockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCECCloth(on root: SCNNode) {
        if root.childNode(withName: "htCECCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCECCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlatStockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCECBase(on root: SCNNode) {
        if root.childNode(withName: "htCECBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCECBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlatStockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCECShadow(on root: SCNNode) {
        if root.childNode(withName: "htCECShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCECShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlatStockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlatStockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
