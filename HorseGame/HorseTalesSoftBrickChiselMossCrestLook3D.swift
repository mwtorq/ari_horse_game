import SceneKit
import UIKit

/// Soft HT SoftBrickChiselMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrickChiselMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBUBlooms(on: root)
        addDBUStems(on: root)
        addDBULeaves(on: root)
        addDBUBees(on: root)
        addDBUDew(on: root)
        addDBUGrass(on: root)
        addDBUButterfly(on: root)
        addDBUStone(on: root)
        addDBUSoil(on: root)
        addDBUCloth(on: root)
        addDBUBase(on: root)
        addDBUShadow(on: root)
        polishSoftBrickChiselMossCrestMaterials(on: root)
    }

    private static func addDBUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrickChiselMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBUStems(on root: SCNNode) {
        if root.childNode(withName: "htDBUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrickChiselMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrickChiselMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBUBees(on root: SCNNode) {
        if root.childNode(withName: "htDBUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrickChiselMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBUDew(on root: SCNNode) {
        if root.childNode(withName: "htDBUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrickChiselMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrickChiselMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrickChiselMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBUStone(on root: SCNNode) {
        if root.childNode(withName: "htDBUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrickChiselMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBrickChiselMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBrickChiselMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBUBase(on root: SCNNode) {
        if root.childNode(withName: "htDBUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBrickChiselMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBrickChiselMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrickChiselMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
