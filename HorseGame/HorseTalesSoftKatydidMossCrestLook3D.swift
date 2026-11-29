import SceneKit
import UIKit

/// Soft HT SoftKatydidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKatydidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFhuBlooms(on: root)
        addFhuStems(on: root)
        addFhuLeaves(on: root)
        addFhuBees(on: root)
        addFhuDew(on: root)
        addFhuGrass(on: root)
        addFhuButterfly(on: root)
        addFhuStone(on: root)
        addFhuSoil(on: root)
        addFhuCloth(on: root)
        addFhuBase(on: root)
        addFhuShadow(on: root)
        polishSoftKatydidMossCrestMaterials(on: root)
    }

    private static func addFhuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFhuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhuBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softKatydidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFhuStems(on root: SCNNode) {
        if root.childNode(withName: "htFhuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhuStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softKatydidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFhuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFhuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhuLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softKatydidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFhuBees(on root: SCNNode) {
        if root.childNode(withName: "htFhuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhuBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softKatydidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFhuDew(on root: SCNNode) {
        if root.childNode(withName: "htFhuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhuDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softKatydidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFhuGrass(on root: SCNNode) {
        if root.childNode(withName: "htFhuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhuGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softKatydidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFhuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFhuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhuButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softKatydidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFhuStone(on root: SCNNode) {
        if root.childNode(withName: "htFhuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhuStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softKatydidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFhuSoil(on root: SCNNode) {
        if root.childNode(withName: "htFhuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhuSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKatydidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFhuCloth(on root: SCNNode) {
        if root.childNode(withName: "htFhuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhuCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKatydidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFhuBase(on root: SCNNode) {
        if root.childNode(withName: "htFhuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhuBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKatydidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFhuShadow(on root: SCNNode) {
        if root.childNode(withName: "htFhuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhuShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKatydidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKatydidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
