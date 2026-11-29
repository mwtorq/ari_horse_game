import SceneKit
import UIKit

/// Soft HT SoftWoodChiselMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodChiselMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBOBlooms(on: root)
        addDBOStems(on: root)
        addDBOLeaves(on: root)
        addDBOBees(on: root)
        addDBODew(on: root)
        addDBOGrass(on: root)
        addDBOButterfly(on: root)
        addDBOStone(on: root)
        addDBOSoil(on: root)
        addDBOCloth(on: root)
        addDBOBase(on: root)
        addDBOShadow(on: root)
        polishSoftWoodChiselMossCrestMaterials(on: root)
    }

    private static func addDBOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBOBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodChiselMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBOStems(on root: SCNNode) {
        if root.childNode(withName: "htDBOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBOStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodChiselMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBOLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodChiselMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBOBees(on root: SCNNode) {
        if root.childNode(withName: "htDBOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBOBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodChiselMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBODew(on root: SCNNode) {
        if root.childNode(withName: "htDBODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBODew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodChiselMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBOGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodChiselMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBOButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodChiselMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBOStone(on root: SCNNode) {
        if root.childNode(withName: "htDBOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBOStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodChiselMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBOSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWoodChiselMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBOCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWoodChiselMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBOBase(on root: SCNNode) {
        if root.childNode(withName: "htDBOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBOBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWoodChiselMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBOShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWoodChiselMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodChiselMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
