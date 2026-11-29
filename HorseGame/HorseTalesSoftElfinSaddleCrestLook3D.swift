import SceneKit
import UIKit

/// Soft HT SoftElfinSaddleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElfinSaddleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJuuBlooms(on: root)
        addJuuStems(on: root)
        addJuuLeaves(on: root)
        addJuuBees(on: root)
        addJuuDew(on: root)
        addJuuGrass(on: root)
        addJuuButterfly(on: root)
        addJuuStone(on: root)
        addJuuSoil(on: root)
        addJuuCloth(on: root)
        addJuuBase(on: root)
        addJuuShadow(on: root)
        polishSoftElfinSaddleCrestMaterials(on: root)
    }

    private static func addJuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJuuBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softElfinSaddleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJuuStems(on root: SCNNode) {
        if root.childNode(withName: "htJuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJuuStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softElfinSaddleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJuuLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softElfinSaddleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJuuBees(on root: SCNNode) {
        if root.childNode(withName: "htJuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJuuBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softElfinSaddleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJuuDew(on root: SCNNode) {
        if root.childNode(withName: "htJuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJuuDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softElfinSaddleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htJuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJuuGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softElfinSaddleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJuuButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softElfinSaddleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJuuStone(on root: SCNNode) {
        if root.childNode(withName: "htJuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJuuStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softElfinSaddleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htJuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJuuSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softElfinSaddleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htJuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJuuCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softElfinSaddleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJuuBase(on root: SCNNode) {
        if root.childNode(withName: "htJuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJuuBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softElfinSaddleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htJuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJuuShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softElfinSaddleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElfinSaddleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
