import SceneKit
import UIKit

/// Soft HT SoftSashOrangeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashOrangeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISTBlooms(on: root)
        addISTStems(on: root)
        addISTLeaves(on: root)
        addISTBees(on: root)
        addISTDew(on: root)
        addISTGrass(on: root)
        addISTButterfly(on: root)
        addISTStone(on: root)
        addISTSoil(on: root)
        addISTCloth(on: root)
        addISTBase(on: root)
        addISTShadow(on: root)
        polishSoftSashOrangeMossCrestMaterials(on: root)
    }

    private static func addISTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashOrangeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISTStems(on root: SCNNode) {
        if root.childNode(withName: "htISTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashOrangeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashOrangeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISTBees(on root: SCNNode) {
        if root.childNode(withName: "htISTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashOrangeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISTDew(on root: SCNNode) {
        if root.childNode(withName: "htISTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashOrangeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISTGrass(on root: SCNNode) {
        if root.childNode(withName: "htISTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashOrangeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashOrangeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISTStone(on root: SCNNode) {
        if root.childNode(withName: "htISTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashOrangeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISTSoil(on root: SCNNode) {
        if root.childNode(withName: "htISTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSashOrangeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISTCloth(on root: SCNNode) {
        if root.childNode(withName: "htISTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSashOrangeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISTBase(on root: SCNNode) {
        if root.childNode(withName: "htISTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSashOrangeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISTShadow(on root: SCNNode) {
        if root.childNode(withName: "htISTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSashOrangeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashOrangeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
