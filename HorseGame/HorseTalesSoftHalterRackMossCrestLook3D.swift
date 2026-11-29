import SceneKit
import UIKit

/// Soft HT SoftHalterRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASTBlooms(on: root)
        addASTStems(on: root)
        addASTLeaves(on: root)
        addASTBees(on: root)
        addASTDew(on: root)
        addASTGrass(on: root)
        addASTButterfly(on: root)
        addASTStone(on: root)
        addASTSoil(on: root)
        addASTCloth(on: root)
        addASTBase(on: root)
        addASTShadow(on: root)
        polishSoftHalterRackMossCrestMaterials(on: root)
    }

    private static func addASTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASTStems(on root: SCNNode) {
        if root.childNode(withName: "htASTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASTBees(on root: SCNNode) {
        if root.childNode(withName: "htASTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASTDew(on root: SCNNode) {
        if root.childNode(withName: "htASTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASTGrass(on root: SCNNode) {
        if root.childNode(withName: "htASTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASTStone(on root: SCNNode) {
        if root.childNode(withName: "htASTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASTSoil(on root: SCNNode) {
        if root.childNode(withName: "htASTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHalterRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASTCloth(on root: SCNNode) {
        if root.childNode(withName: "htASTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHalterRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASTBase(on root: SCNNode) {
        if root.childNode(withName: "htASTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHalterRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASTShadow(on root: SCNNode) {
        if root.childNode(withName: "htASTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHalterRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
