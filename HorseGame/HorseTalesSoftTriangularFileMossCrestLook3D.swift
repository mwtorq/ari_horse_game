import SceneKit
import UIKit

/// Soft HT SoftTriangularFileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTriangularFileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUABlooms(on: root)
        addCUAStems(on: root)
        addCUALeaves(on: root)
        addCUABees(on: root)
        addCUADew(on: root)
        addCUAGrass(on: root)
        addCUAButterfly(on: root)
        addCUAStone(on: root)
        addCUASoil(on: root)
        addCUACloth(on: root)
        addCUABase(on: root)
        addCUAShadow(on: root)
        polishSoftTriangularFileMossCrestMaterials(on: root)
    }

    private static func addCUABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTriangularFileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUAStems(on root: SCNNode) {
        if root.childNode(withName: "htCUAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTriangularFileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTriangularFileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUABees(on root: SCNNode) {
        if root.childNode(withName: "htCUABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTriangularFileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUADew(on root: SCNNode) {
        if root.childNode(withName: "htCUADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTriangularFileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTriangularFileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTriangularFileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUAStone(on root: SCNNode) {
        if root.childNode(withName: "htCUAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTriangularFileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUASoil(on root: SCNNode) {
        if root.childNode(withName: "htCUASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTriangularFileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUACloth(on root: SCNNode) {
        if root.childNode(withName: "htCUACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTriangularFileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUABase(on root: SCNNode) {
        if root.childNode(withName: "htCUABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTriangularFileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTriangularFileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTriangularFileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
