import SceneKit
import UIKit

/// Soft HT SoftSeatedOutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeatedOutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGPBlooms(on: root)
        addCGPStems(on: root)
        addCGPLeaves(on: root)
        addCGPBees(on: root)
        addCGPDew(on: root)
        addCGPGrass(on: root)
        addCGPButterfly(on: root)
        addCGPStone(on: root)
        addCGPSoil(on: root)
        addCGPCloth(on: root)
        addCGPBase(on: root)
        addCGPShadow(on: root)
        polishSoftSeatedOutMossCrestMaterials(on: root)
    }

    private static func addCGPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeatedOutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGPStems(on root: SCNNode) {
        if root.childNode(withName: "htCGPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeatedOutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeatedOutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGPBees(on root: SCNNode) {
        if root.childNode(withName: "htCGPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeatedOutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGPDew(on root: SCNNode) {
        if root.childNode(withName: "htCGPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeatedOutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeatedOutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeatedOutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGPStone(on root: SCNNode) {
        if root.childNode(withName: "htCGPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeatedOutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeatedOutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeatedOutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGPBase(on root: SCNNode) {
        if root.childNode(withName: "htCGPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeatedOutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeatedOutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeatedOutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
