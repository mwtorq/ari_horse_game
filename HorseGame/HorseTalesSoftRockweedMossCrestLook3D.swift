import SceneKit
import UIKit

/// Soft HT SoftRockweedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRockweedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYejBlooms(on: root)
        addYejStems(on: root)
        addYejLeaves(on: root)
        addYejBees(on: root)
        addYejDew(on: root)
        addYejGrass(on: root)
        addYejButterfly(on: root)
        addYejStone(on: root)
        addYejSoil(on: root)
        addYejCloth(on: root)
        addYejBase(on: root)
        addYejShadow(on: root)
        polishSoftRockweedMossCrestMaterials(on: root)
    }

    private static func addYejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYejBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRockweedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYejStems(on root: SCNNode) {
        if root.childNode(withName: "htYejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYejStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRockweedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYejLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRockweedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYejBees(on root: SCNNode) {
        if root.childNode(withName: "htYejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYejBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRockweedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYejDew(on root: SCNNode) {
        if root.childNode(withName: "htYejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYejDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRockweedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYejGrass(on root: SCNNode) {
        if root.childNode(withName: "htYejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYejGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRockweedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYejButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRockweedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYejStone(on root: SCNNode) {
        if root.childNode(withName: "htYejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYejStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRockweedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYejSoil(on root: SCNNode) {
        if root.childNode(withName: "htYejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYejSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRockweedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYejCloth(on root: SCNNode) {
        if root.childNode(withName: "htYejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYejCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRockweedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYejBase(on root: SCNNode) {
        if root.childNode(withName: "htYejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYejBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRockweedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYejShadow(on root: SCNNode) {
        if root.childNode(withName: "htYejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYejShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRockweedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRockweedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
