import SceneKit
import UIKit

/// Soft HT SoftRainBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRainBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addObiBlooms(on: root)
        addObiStems(on: root)
        addObiLeaves(on: root)
        addObiBees(on: root)
        addObiDew(on: root)
        addObiGrass(on: root)
        addObiButterfly(on: root)
        addObiStone(on: root)
        addObiSoil(on: root)
        addObiCloth(on: root)
        addObiBase(on: root)
        addObiShadow(on: root)
        polishSoftRainBootMossCrestMaterials(on: root)
    }

    private static func addObiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htObiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRainBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addObiStems(on root: SCNNode) {
        if root.childNode(withName: "htObiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRainBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addObiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htObiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRainBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addObiBees(on root: SCNNode) {
        if root.childNode(withName: "htObiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRainBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addObiDew(on root: SCNNode) {
        if root.childNode(withName: "htObiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRainBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addObiGrass(on root: SCNNode) {
        if root.childNode(withName: "htObiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRainBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addObiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htObiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRainBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addObiStone(on root: SCNNode) {
        if root.childNode(withName: "htObiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRainBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addObiSoil(on root: SCNNode) {
        if root.childNode(withName: "htObiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRainBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addObiCloth(on root: SCNNode) {
        if root.childNode(withName: "htObiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRainBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addObiBase(on root: SCNNode) {
        if root.childNode(withName: "htObiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRainBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addObiShadow(on root: SCNNode) {
        if root.childNode(withName: "htObiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRainBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRainBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
