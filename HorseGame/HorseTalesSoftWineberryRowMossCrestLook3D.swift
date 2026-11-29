import SceneKit
import UIKit

/// Soft HT SoftWineberryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWineberryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALABlooms(on: root)
        addALAStems(on: root)
        addALALeaves(on: root)
        addALABees(on: root)
        addALADew(on: root)
        addALAGrass(on: root)
        addALAButterfly(on: root)
        addALAStone(on: root)
        addALASoil(on: root)
        addALACloth(on: root)
        addALABase(on: root)
        addALAShadow(on: root)
        polishSoftWineberryRowMossCrestMaterials(on: root)
    }

    private static func addALABlooms(on root: SCNNode) {
        if root.childNode(withName: "htALABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWineberryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALAStems(on root: SCNNode) {
        if root.childNode(withName: "htALAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWineberryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALALeaves(on root: SCNNode) {
        if root.childNode(withName: "htALALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWineberryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALABees(on root: SCNNode) {
        if root.childNode(withName: "htALABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWineberryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALADew(on root: SCNNode) {
        if root.childNode(withName: "htALADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWineberryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALAGrass(on root: SCNNode) {
        if root.childNode(withName: "htALAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWineberryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWineberryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALAStone(on root: SCNNode) {
        if root.childNode(withName: "htALAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWineberryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALASoil(on root: SCNNode) {
        if root.childNode(withName: "htALASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWineberryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALACloth(on root: SCNNode) {
        if root.childNode(withName: "htALACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWineberryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALABase(on root: SCNNode) {
        if root.childNode(withName: "htALABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWineberryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALAShadow(on root: SCNNode) {
        if root.childNode(withName: "htALAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWineberryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWineberryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
