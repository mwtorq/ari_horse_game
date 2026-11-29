import SceneKit
import UIKit

/// Soft HT SoftLeakDetectorGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeakDetectorGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXYBlooms(on: root)
        addEXYStems(on: root)
        addEXYLeaves(on: root)
        addEXYBees(on: root)
        addEXYDew(on: root)
        addEXYGrass(on: root)
        addEXYButterfly(on: root)
        addEXYStone(on: root)
        addEXYSoil(on: root)
        addEXYCloth(on: root)
        addEXYBase(on: root)
        addEXYShadow(on: root)
        polishSoftLeakDetectorGasMossCrestMaterials(on: root)
    }

    private static func addEXYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeakDetectorGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXYStems(on root: SCNNode) {
        if root.childNode(withName: "htEXYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeakDetectorGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeakDetectorGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXYBees(on root: SCNNode) {
        if root.childNode(withName: "htEXYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeakDetectorGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXYDew(on root: SCNNode) {
        if root.childNode(withName: "htEXYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeakDetectorGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeakDetectorGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeakDetectorGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXYStone(on root: SCNNode) {
        if root.childNode(withName: "htEXYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeakDetectorGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeakDetectorGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeakDetectorGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXYBase(on root: SCNNode) {
        if root.childNode(withName: "htEXYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeakDetectorGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeakDetectorGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeakDetectorGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
