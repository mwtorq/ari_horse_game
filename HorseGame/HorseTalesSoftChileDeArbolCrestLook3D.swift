import SceneKit
import UIKit

/// Soft HT SoftChileDeArbolCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChileDeArbolCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCdaBlooms(on: root)
        addCdaStems(on: root)
        addCdaLeaves(on: root)
        addCdaBees(on: root)
        addCdaDew(on: root)
        addCdaGrass(on: root)
        addCdaButterfly(on: root)
        addCdaStone(on: root)
        addCdaSoil(on: root)
        addCdaCloth(on: root)
        addCdaBase(on: root)
        addCdaShadow(on: root)
        polishSoftChileDeArbolCrestMaterials(on: root)
    }

    private static func addCdaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCdaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdaBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChileDeArbolCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdaStems(on root: SCNNode) {
        if root.childNode(withName: "htCdaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdaStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChileDeArbolCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCdaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCdaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdaLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChileDeArbolCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCdaBees(on root: SCNNode) {
        if root.childNode(withName: "htCdaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdaBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChileDeArbolCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdaDew(on root: SCNNode) {
        if root.childNode(withName: "htCdaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdaDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChileDeArbolCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCdaGrass(on root: SCNNode) {
        if root.childNode(withName: "htCdaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdaGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChileDeArbolCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCdaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCdaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdaButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChileDeArbolCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdaStone(on root: SCNNode) {
        if root.childNode(withName: "htCdaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdaStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChileDeArbolCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCdaSoil(on root: SCNNode) {
        if root.childNode(withName: "htCdaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdaSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChileDeArbolCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdaCloth(on root: SCNNode) {
        if root.childNode(withName: "htCdaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdaCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChileDeArbolCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdaBase(on root: SCNNode) {
        if root.childNode(withName: "htCdaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdaBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChileDeArbolCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdaShadow(on root: SCNNode) {
        if root.childNode(withName: "htCdaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdaShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChileDeArbolCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChileDeArbolCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
