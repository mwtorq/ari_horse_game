import SceneKit
import UIKit

/// Soft HT SoftCoreopsisCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreopsisCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCoxBlooms(on: root)
        addCoxStems(on: root)
        addCoxLeaves(on: root)
        addCoxBees(on: root)
        addCoxDew(on: root)
        addCoxGrass(on: root)
        addCoxButterfly(on: root)
        addCoxStone(on: root)
        addCoxSoil(on: root)
        addCoxCloth(on: root)
        addCoxBase(on: root)
        addCoxShadow(on: root)
        polishSoftCoreopsisCrestMaterials(on: root)
    }

    private static func addCoxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCoxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreopsisCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCoxStems(on root: SCNNode) {
        if root.childNode(withName: "htCoxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreopsisCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCoxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCoxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreopsisCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCoxBees(on root: SCNNode) {
        if root.childNode(withName: "htCoxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreopsisCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCoxDew(on root: SCNNode) {
        if root.childNode(withName: "htCoxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreopsisCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCoxGrass(on root: SCNNode) {
        if root.childNode(withName: "htCoxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreopsisCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCoxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCoxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreopsisCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCoxStone(on root: SCNNode) {
        if root.childNode(withName: "htCoxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreopsisCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCoxSoil(on root: SCNNode) {
        if root.childNode(withName: "htCoxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreopsisCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCoxCloth(on root: SCNNode) {
        if root.childNode(withName: "htCoxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreopsisCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCoxBase(on root: SCNNode) {
        if root.childNode(withName: "htCoxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreopsisCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCoxShadow(on root: SCNNode) {
        if root.childNode(withName: "htCoxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoreopsisCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreopsisCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
